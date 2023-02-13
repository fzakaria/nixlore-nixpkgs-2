From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: 2.06 -> 2.07
Date: Mon, 13 Feb 2023 13:08:13 +0000
Message-ID: <210839.c1427914067@nixpkgs.nixlore.dev>
In-Reply-To: <210839@nixpkgs.nixlore.dev>
References: <210839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210839#issuecomment-1427914067
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Regarding our packaging of lesspipe, we are actually missing a HUGE number of program in the wrapper, whether intended or not, see https://github.com/wofr06/lesspipe#42-list-of-preprocessed-file-types. However supporting all of them would bloat the closure size beyond acceptance.
