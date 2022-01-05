From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit-learn doesn't build on 21.11
Date: Wed, 05 Jan 2022 01:01:00 +0000
Message-ID: <153202.c1005293003@nixpkgs.nixlore.dev>
In-Reply-To: <153202@nixpkgs.nixlore.dev>
References: <153202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153202#issuecomment-1005293003
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an instance of https://github.com/scikit-learn/scikit-learn/issues/21340, might be fixed by updating (backporting) scikit-learn to v1.0.2 (changelog: https://scikit-learn.org/dev/whats_new/v1.0.html#version-1-0-2). See PR for update: https://github.com/NixOS/nixpkgs/pull/153524
