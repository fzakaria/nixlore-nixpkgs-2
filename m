From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.4.1 -> 0.5.0
Date: Tue, 02 Jun 2020 21:10:09 +0000
Message-ID: <89081.c637808342@nixpkgs.nixlore.dev>
In-Reply-To: <89081@nixpkgs.nixlore.dev>
References: <89081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89081#issuecomment-637808342
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog says

> 	* A backwards-incompatible change, since the sizeof cpu_raw_data_t and	  cpu_id_t are now different

So the dependent need checking; however it seems that they built ok?

Not sure if this can be merged.
