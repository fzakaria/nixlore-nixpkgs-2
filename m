From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsum: init
Date: Wed, 04 Aug 2021 08:54:30 +0000
Message-ID: <132626.c892486172@nixpkgs.nixlore.dev>
In-Reply-To: <132626@nixpkgs.nixlore.dev>
References: <132626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132626#issuecomment-892486172
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is built indirectly by hydra, but not on ofborg by default. I'm not aware of any use cases for tarsum other than dockerTools, but my imagination is limited and making it more like a regular package is good for maintenance.

@GrahamcOfBorg build dockerTools.tarsum

^ first and last time I write this, I suppose :)
