From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Fri, 05 Aug 2022 07:43:45 +0000
Message-ID: <179912.c1206147994@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1206147994
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `cudaPackages.cuda-samples` is known broken based on the comment in this PR
* `mathematica-cuda` is an existing failure due to missing the installer download

That leaves ethminer-cuda and cupy, which appear to be broken by this 11.7 upgrade. @dguibert could you add the appropriate overrides to keep these two packages on 11.6 (or whatever the appropriate versions are)?
