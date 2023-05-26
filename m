From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apko: 0.4.0 -> 0.8.0
Date: Fri, 26 May 2023 08:46:15 +0000
Message-ID: <228007.c1564029307@nixpkgs.nixlore.dev>
In-Reply-To: <228007@nixpkgs.nixlore.dev>
References: <228007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228007#issuecomment-1564029307
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try :see_no_evil: 

@ofborg build apko

Some nits: I personally prefer putting `preCheck` above `postInstall` since it is executed in that order, and we probably want to restore the `runHook preInstallCheck` line
