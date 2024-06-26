From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 26 Jun 2024 00:47:22 +0000
Message-ID: <256230.c2190305672@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-2190305672
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...merge this PR by next Monday

Wrong Monday. I now fixed the `/dev/video*` issue and added release notes. I also changed slightly the paths for these "gpu tests" (cf the commit message for https://github.com/NixOS/nixpkgs/pull/256230/commits/d6b3abcb87e64c6d5cce79c22eca3bdccd160fd3). The `exportReferencesGraph` logic can be rewritten later as part of the effort for making nvidia's [CDI integration work](https://github.com/NixOS/nixpkgs/issues/290609#exportReferencesGraph).

Waiting for ofborg and merging in the morning.
