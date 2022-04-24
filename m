From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.2.4 -> 4.2.5
Date: Sun, 24 Apr 2022 01:03:18 +0000
Message-ID: <170025.rc857050289@nixpkgs.nixlore.dev>
In-Reply-To: <170025.patch.21458a47a5dd@nixpkgs.nixlore.dev>
References: <170025@nixpkgs.nixlore.dev> <170025.patch.21458a47a5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170025#discussion_r857050289
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
> @@ -206,7 +204,7 @@ GEM
>        webrick (~> 1.7.0)
>  
>  PLATFORMS
> -  ruby
> +  x86_64-linux

I guess this line needs to be reverted?
