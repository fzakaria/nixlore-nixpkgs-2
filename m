From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: fix ICD vendor path for NixOS
Date: Tue, 09 Nov 2021 03:44:38 +0000
Message-ID: <145150.c963789811@nixpkgs.nixlore.dev>
In-Reply-To: <145150@nixpkgs.nixlore.dev>
References: <145150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145150#issuecomment-963789811
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works here, but reviewers should know that you need to have the correct opencl driver installed, otherwise `clinfo` will just segfault.
