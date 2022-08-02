From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Tue, 02 Aug 2022 16:00:05 +0000
Message-ID: <184652.c1202899805@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1202899805
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gtk3` to `buildInputs` seems to do the trick. I decided to make `buildInputs = runtimeDeps` since this should avoid forgetting to add something in the future, but I am not sure if this will cause any problems.

CC @IvarWithoutBones.
