From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure that `torchvision` uses the same `cudatoolkit` version as `pytorch`
Date: Mon, 04 Apr 2022 23:31:07 +0000
Message-ID: <166948.c1088120010@nixpkgs.nixlore.dev>
In-Reply-To: <166948@nixpkgs.nixlore.dev>
References: <166948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166948#issuecomment-1088120010
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. _Yet another_ thought: different releases of cuda -> different supported gencodes (motived by now seeing mxnet fail trying to pass `-gencode sm_30` to nvcc from cuda 11.4)
