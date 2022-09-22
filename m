From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Thu, 22 Sep 2022 07:20:26 +0000
Message-ID: <162137.c1254628249@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1254628249
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Over longer term, Hydra won't have native x86_64-darwin builders.

@cole-h @grahamc Can we configure ofborg to do emulated builds like hydra? We'll probably just keep tripping over stuff like this otherwise.
