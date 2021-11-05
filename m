From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 3.1.0 -> 3.2.0
Date: Fri, 05 Nov 2021 23:58:03 +0000
Message-ID: <144376.r799390214@nixpkgs.nixlore.dev>
In-Reply-To: <144376@nixpkgs.nixlore.dev>
References: <144376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144376#pullrequestreview-799390214
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Need to get gnumake in kubebuilder's $PATH:

```
Error: failed to create API: unable to run post-scaffold tasks of "base.go.kubebuilder.io/v3": exec: "make": executable file not found in $PATH
```
