From: "mentalblock" <mentalblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minikube's kube-proxy fails
Date: Mon, 17 May 2021 23:05:39 +0000
Message-ID: <123315.c842698412@nixpkgs.nixlore.dev>
In-Reply-To: <123315@nixpkgs.nixlore.dev>
References: <123315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123315#issuecomment-842698412
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also tried using the podman driver with minikube:
`minikube start --driver=podman --container-runtime=cri-o`

With this driver, the problem with kube-proxy still persists.
