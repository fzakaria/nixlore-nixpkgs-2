From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Mon, 08 Aug 2022 18:20:00 +0000
Message-ID: <185234.c1208456226@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1208456226
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm inclined to use the full word _configuration_ for the "sum of all modules" as represented by the example of `/etc/nixos/configuration.nix`.

We could call this the _instance_.

* **instance**: the result of computing the module fixpoint, the return value of `evalModules`

Not sure how intuitive that is though, and I don't think we'll stop using "configuration" for the modules that constitute a NixOS instance.
There's a slight collision with AWS EC2 when the two don't exactly line up. E.g. an AMI is derived from one NixOS instance, but in turn produces multiple EC2 instances. Not great, but also not terrible?
