From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: enable bloat by default
Date: Wed, 28 Apr 2021 15:14:25 +0000
Message-ID: <121042.c828539137@nixpkgs.nixlore.dev>
In-Reply-To: <121042@nixpkgs.nixlore.dev>
References: <121042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121042#issuecomment-828539137
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly "with bloat" cannot be built on Hydra because part of its build chain creates an output with a significantly large sparse file. However, the NAR format doesn't know about sparse files and the output becomes too large and is rejected.
