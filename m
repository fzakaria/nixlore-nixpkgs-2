From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Fri, 05 Aug 2022 22:28:34 +0000
Message-ID: <179912.c1207059477@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1207059477
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mm, I see what you mean. It appears that merging this did break eval however. I haven't dug into all the details just yet, but the [logs](https://gist.github.com/GrahamcOfBorg/45ac7f5bc9e02a74cb1e4264f365417f) suggest it has something to do with TensorRT...
