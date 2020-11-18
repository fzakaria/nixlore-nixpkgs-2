From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.57 -> 3.59
Date: Wed, 18 Nov 2020 13:33:13 +0000
Message-ID: <100765.c729679588@nixpkgs.nixlore.dev>
In-Reply-To: <100765@nixpkgs.nixlore.dev>
References: <100765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100765#issuecomment-729679588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that we can also do is to change/decouple `cacert.src`.  That should be the only thing causing mass rebuilds, and I don't expect we need to update it so often.  Maybe the output doesn't even change often.
