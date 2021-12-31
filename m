From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terraform-providers: cleanup
Date: Fri, 31 Dec 2021 22:26:18 +0000
Message-ID: <152652.c1003460016@nixpkgs.nixlore.dev>
In-Reply-To: <152652@nixpkgs.nixlore.dev>
References: <152652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152652#issuecomment-1003460016
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`terraform-full` works on darwin now, it didn't previously as there was two linux only providers. If we add any other platform specific providers we'll need to filter them somehow if we want to keep `terraform-full` working on all platforms.
