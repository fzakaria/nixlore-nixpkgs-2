From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: fix undefined reference to 'crypt'
Date: Fri, 04 Nov 2022 16:11:54 +0000
Message-ID: <199440.c1303820246@nixpkgs.nixlore.dev>
In-Reply-To: <199440@nixpkgs.nixlore.dev>
References: <199440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199440#issuecomment-1303820246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably go into buildInputs, given the fact that it is linked and needs to be available at runtime.
