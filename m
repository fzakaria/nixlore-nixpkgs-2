From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Sat, 06 Aug 2022 10:16:42 +0000
Message-ID: <179912.c1207188870@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1207188870
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mm, I see what you mean. It appears that merging this did break eval however. I haven't dug into all the details just yet, but the [logs](https://gist.github.com/GrahamcOfBorg/45ac7f5bc9e02a74cb1e4264f365417f) suggest it has something to do with TensorRT...

Adding a line: `"11.7" = "8.4.0";` to tensorRTDefaultVersion should be enough.
