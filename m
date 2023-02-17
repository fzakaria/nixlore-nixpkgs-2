From: "hw-lunemann" <hw-lunemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Fri, 17 Feb 2023 13:54:29 +0000
Message-ID: <213366.c1434683472@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1434683472
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @Atemu found in https://github.com/ValveSoftware/steam-runtime/issues/562 , the so we need is part of `elfutils`, shall we just plug it into the FHS environment?
