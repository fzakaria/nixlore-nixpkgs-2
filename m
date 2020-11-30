From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: init at nightly-2020-11-30
Date: Mon, 30 Nov 2020 22:23:19 +0000
Message-ID: <105433.c736092194@nixpkgs.nixlore.dev>
In-Reply-To: <105433@nixpkgs.nixlore.dev>
References: <105433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105433#issuecomment-736092194
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly the same results as @RaghavSood 

The package builds just fine, but any attempt to run an swf file produces

```
Fatal error:
Ruffle requires hardware acceleration, but no compatible graphics device was found supporting Vulkan, DirectX 12, Metal or Web GPU
```

I don't know whether it is my machine causing problems, or the derivation being incorrect. I have an nvidia GPU, if that helps with investigation.
