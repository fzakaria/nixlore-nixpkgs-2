From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: Enabling rt-scheduler fails
Date: Thu, 09 Mar 2023 15:57:07 +0000
Message-ID: <219926.c1462309715@nixpkgs.nixlore.dev>
In-Reply-To: <219926@nixpkgs.nixlore.dev>
References: <219926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219926#issuecomment-1462309715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you do "journalctl --boot=0 | grep scheduler" and see if you get the same message as i do on the title
