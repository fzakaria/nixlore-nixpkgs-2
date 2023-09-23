From: "ktrinh-anduril" <ktrinh-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sat, 23 Sep 2023 03:09:39 +0000
Message-ID: <251898.c1732193436@nixpkgs.nixlore.dev>
In-Reply-To: <251898@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#issuecomment-1732193436
X-GitHub-Login: ktrinh-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the detailed feedbacks! I added a `dtsSource` option that can be used instead of `dtbSource`, also moved the preprocessors_flag and extraIncludePaths options to be part of the overlay type
