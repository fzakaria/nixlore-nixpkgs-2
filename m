From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casdoor: init at 1.343.0
Date: Mon, 19 Jun 2023 19:37:26 +0000
Message-ID: <238638.c1597670753@nixpkgs.nixlore.dev>
In-Reply-To: <238638@nixpkgs.nixlore.dev>
References: <238638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238638#issuecomment-1597670753
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox I seem to have hit a roadblock. You can run the app by something like ` driverName=sqlite dataSourceName="casdoor.db"  ./result/bin/casdoor` and open `localhost:8000` but the given username password `admin` and `123` is not working. 

I am not sure where the issue is, but potentially

- the webroot patch is wrong (maybe important - https://github.com/search?q=repo%3Acasdoor%2Fcasdoor+web%2Fbuild&type=code) 
- I have missed some build step
- maybe other databases than sqlite will work?
- maybe some other environment variable is required?

https://casdoor.org/docs/basic/server-installation


Please let me know if you have some clues.
