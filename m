From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Fri, 14 Jan 2022 22:27:36 +0000
Message-ID: <154764.c1013515825@nixpkgs.nixlore.dev>
In-Reply-To: <154764@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#issuecomment-1013515825
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 thanks for your quick and very thorough review! 
I revised everything according to your suggestions. 

Do you want me to split this PR into the separate packages? Or can we leave it as one?

I reverted the chages to eventlet, but it still evaluates to 547 updated packages. Also some of those changes break packages with very narrow requirements (e.g. mcstatus has dnspython==2.1.0 as requirement). How do I find the commit that causes the mass-rebuild?

Should I split the updated packages into isolated PR's and fix any downstream breakages? How is this usually managed?

Thanks for your time!
