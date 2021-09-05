From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Sun, 05 Sep 2021 20:37:48 +0000
Message-ID: <136402.r746681065@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#pullrequestreview-746681065
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't have time to test it yet / investigate if this affects the other outputs and their closure sizes but the diff LGTM now and enabling it by default on Linux seems reasonable (due to the separate output).

Reviewed-by: primeos <primeos@users.noreply.github.com>
