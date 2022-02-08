From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Tue, 08 Feb 2022 17:14:15 +0000
Message-ID: <158089.c1032860022@nixpkgs.nixlore.dev>
In-Reply-To: <158089@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#issuecomment-1032860022
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank I have successfully built and run your current branch on a Raspberry Pi 4 cluster:

![k3s-euank](https://user-images.githubusercontent.com/5861043/153039384-a8868ad5-9657-42e8-9201-70c3d8ad1250.png)

Nix upgraded it successfully:
![k3s-nodes](https://user-images.githubusercontent.com/5861043/153039401-bf3f1c7e-bd7f-4af7-bb7c-732b931a6cb1.png)

Bootstrapped from scratch also worked:
![image](https://user-images.githubusercontent.com/5861043/153046717-91169c15-40fc-4517-bb47-faa75a1f0d41.png)

My services are running fine. I haven't tested traefik.

Sorry for not being of much use on the packaging.
