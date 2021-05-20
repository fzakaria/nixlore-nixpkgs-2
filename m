From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubernetes does not allow other runtimes than docker
Date: Thu, 20 May 2021 08:02:25 +0000
Message-ID: <114247.c844835978@nixpkgs.nixlore.dev>
In-Reply-To: <114247@nixpkgs.nixlore.dev>
References: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247#issuecomment-844835978
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this issue was fixed with the introduction of `services.kubernetes.kubelet.containerRuntime`
  And
`services.kubernetes.kubelet.containerRuntimeEndpoint` .. 

These options were introduced _after_ this issue was opened.

I vote for closing this one.

Feel free to open new issues if you experience problems with any CRI-compliant runtime.
