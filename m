From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.12.1 -> 1.13.1
Date: Fri, 30 Dec 2022 11:37:25 +0000
Message-ID: <207845.c1367873229@nixpkgs.nixlore.dev>
In-Reply-To: <207845@nixpkgs.nixlore.dev>
References: <207845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207845#issuecomment-1367873229
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built and tested the obs-plugin and it builds but different from before it has issues with de-terminating the input source/video source (same-configuration just rebuild of my system with the two commits cherry-picked). So either we mark it as broken/abandon it as unmaintained (described above) or we dig further into the issue?

```
error: [obs-backgroundremoval] Invalid Feed Input Name: �
```
(full log: https://gist.github.com/SebTM/944996f9b2d4d31ede820d5b9e597c29)
