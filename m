From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 20:33:01 +0000
Message-ID: <256324.c1839430361@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1839430361
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I wasn't clear; I had tried to move the code to master but I ran into the infinite recursion error. I suspect it's because we can't have the presence of an attribute depend on the value of another one of the attributes in the package set?

Intuitively, this shouldn't be an issue because we `cudaVersion` can be evaluated without ever referring `saxpy`. Well let's look into this later
