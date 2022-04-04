From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Mon, 04 Apr 2022 14:03:24 +0000
Message-ID: <166601.c1087599380@nixpkgs.nixlore.dev>
In-Reply-To: <166601@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#issuecomment-1087599380
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien was kind enough to help me begin to understand

* how landing this narrow change might lead to undesirable incompatible churn in the options interface presented to users 
* how I might use freeform and other features of the type system to convert the whole configuration to something nice

So I will make some attempts to convert the top-level configuration option to a freeform type of some sort.
