From: "tewkanz" <tewkanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Sun, 07 Aug 2022 04:36:35 +0000
Message-ID: <184652.c1207329695@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1207329695
X-GitHub-Login: tewkanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the directory containing the settings schemas is getting correctly added to the wrapper's XDG_DATA_DIRS environment variable, and it no longer crashes after removing my overlay. Thanks!
