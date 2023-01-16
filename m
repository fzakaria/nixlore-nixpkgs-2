From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 11:09:36 +0000
Message-ID: <210685.c1383880988@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1383880988
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry I am just so used to -- being able to separate the "rest" of the options.
I think it would be nice to still have the option for including a custom env file, to have a standard julia environment for the system (for example IJulia and other pkgs where I might want to regenerate the configuration when the path to julia changes) or simply packages I always want to have anyway.
But there is probably a way with the current implementation, I'll try it later and provide some feedback.
