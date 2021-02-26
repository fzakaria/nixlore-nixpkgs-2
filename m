From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: 1.20.4 -> 1.21.0
Date: Fri, 26 Feb 2021 14:49:06 +0000
Message-ID: <114178.c786692540@nixpkgs.nixlore.dev>
In-Reply-To: <114178@nixpkgs.nixlore.dev>
References: <114178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114178#issuecomment-786692540
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python native messenger is [deprecated](https://github.com/tridactyl/tridactyl/blob/master/native/README.md). We should switch to the nim version eventually, but the python version should still be compatible for now. The new implementation was [introduced](https://github.com/tridactyl/tridactyl/blob/1e53d227eb8bdd6f063b99436b18393150048d1b/CHANGELOG.md) together with tridactyl 1.21.0 and there were no relevant changes to the now deprecated python implementation.

I think it is better to keep the version at 1.20.4 until we have updated to the nim version or until there are relevant changes to the python version.
