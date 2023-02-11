From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeshark: init at 38.5
Date: Sat, 11 Feb 2023 21:27:22 +0000
Message-ID: <215481.rc1103699398@nixpkgs.nixlore.dev>
In-Reply-To: <215481.patch.0fcc1b8ef832@nixpkgs.nixlore.dev>
References: <215481@nixpkgs.nixlore.dev> <215481.patch.0fcc1b8ef832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215481#discussion_r1103699398
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeshark/default.nix b/pkgs/applications/networking/cluster/kubeshark/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = " The API Traffic Viewer for Kubernetes";
> +    longDescription = ''
> +      The API traffic viewer for Kubernetes providing real-time, protocol-aware visibility into Kubernetes’ internal network,
> +      capturing, dissecting and monitoring all traffic and payloads going in, out and across containers, pods, nodes and clusters.
> +      Think TCPDump and Wireshark re-invented for Kubernetes
> +    '';
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.bryanasdev000 ];

```suggestion
    maintainers = with maintainers; [ bryanasdev000 ];
```
