From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [staging] python3: 3.8 -> 3.9
Date: Sat, 03 Jul 2021 09:35:15 +0000
Message-ID: <128634.c873377717@nixpkgs.nixlore.dev>
In-Reply-To: <128634@nixpkgs.nixlore.dev>
References: <128634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128634#issuecomment-873377717
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm It looks like `google-compute-engine` doesn't require `boto` (which doesn't support Python 3.9) in newer versions: https://github.com/GoogleCloudPlatform/compute-image-packages/blob/506b9a0dbffec5620887660cd42c57b3cbbadba6/packages/python-google-compute-engine/setup.py#L23-L26
Could you look into updating it?
