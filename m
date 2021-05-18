From: "mentalblock" <mentalblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minikube's kube-proxy fails
Date: Tue, 18 May 2021 18:08:09 +0000
Message-ID: <123315.c843411730@nixpkgs.nixlore.dev>
In-Reply-To: <123315@nixpkgs.nixlore.dev>
References: <123315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123315#issuecomment-843411730
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to a kernel upgrade. These are related issues:
https://github.com/kubernetes-sigs/kind/issues/2240

Seems the problem originates from a kernel upgrade. There is a workaround mentioned https://serverfault.com/questions/1063166/kube-proxy-wont-start-in-minikube-because-of-permission-denied-issue-with-proc
