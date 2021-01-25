From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.uwsgi not creating runDir directory
Date: Mon, 25 Jan 2021 12:53:15 +0000
Message-ID: <110691.c766795288@nixpkgs.nixlore.dev>
In-Reply-To: <110691@nixpkgs.nixlore.dev>
References: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691#issuecomment-766795288
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Ah, ok! So, could `RuntimeDirectory` be used here? It would create the directory during every service start and deletes it at every service stop?
