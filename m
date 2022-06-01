From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on master: a 'i686-linux' with features {} is required to build ..., but I am a 'x86_64-linux'
Date: Wed, 01 Jun 2022 12:39:07 +0000
Message-ID: <168192.c1143557430@nixpkgs.nixlore.dev>
In-Reply-To: <168192@nixpkgs.nixlore.dev>
References: <168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168192#issuecomment-1143557430
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Derive([("dev","/nix/store/kxfkd49p7dqni76ly5z7sa68q2cvhxgl-libva-minimal-1.8.3-dev","",""),("out","/nix/store/7izzy1kkf1n1p1fb3c8m1n9x87a310pb-libva-minimal-1.8.3","","")],[("/nix/store/9yzkf5d6435khl8ncjvf9dj50zpll1b0-stdenv-linux.drv",["out"]),("/nix/store/dy27fbfn2yghk83vmph2jq7jipxyvrmf-hook.drv",["out"]),("/nix/store/fq4fc3xjs3wav959d1nvq1j8p4vk8cyn-bash-5.1-p16.drv",["out"]),("/nix/store/kf9qa2kls84qh35ggmg54ykrax6rlxb4-source.drv",["out"]),("/nix/store/p9adh7gf6wlnzwiw10lbwkilyk6wm71j-pkg-config-wrapper-0.29.2.drv",["out"]),("/nix/store/plmm369qy9mcsy43znpfhbhk8kfp3lph-libdrm-2.4.110.drv",["dev"])],["/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],"i686-linux","/nix/store/rbjx88kxglgayf26b0gl2p9k5v725bnd-bash-5.1-p16/bin/bash",["-e","/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],[("buildInputs","/nix/store/0wj7zbx5mqmmc0pdviqshr8h0wp9va28-libdrm-2.4.110-dev"),("builder","/nix/store/rbjx88kxglgayf26b0gl2p9k5v725bnd-bash-5.1-p16/bin/bash"),("configureFlags","--with-drivers-path=/run/opengl-driver-32/lib/dri:/usr/lib/dri:/usr/lib32/dri"),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("dev","/nix/store/kxfkd49p7dqni76ly5z7sa68q2cvhxgl-libva-minimal-1.8.3-dev"),("doCheck",""),("doInstallCheck",""),("installFlags","dummy_drv_video_ladir=$(out)/lib/dri"),("name","libva-minimal-1.8.3"),("nativeBuildInputs","/nix/store/j7pvybv673rm50g2jkfdlfk0p0hgwndn-hook /nix/store/hmxf69h6n94ycd48hj71ayc4d6h6kgvf-pkg-config-wrapper-0.29.2"),("out","/nix/store/7izzy1kkf1n1p1fb3c8m1n9x87a310pb-libva-minimal-1.8.3"),("outputs","dev out"),("patches",""),("pname","libva-minimal"),("propagatedBuildInputs",""),("propagatedNativeBuildInputs",""),("src","/nix/store/rnjfs2snrhqifr5z2337qzjh021x68sv-source"),("stdenv","/nix/store/7f0ygfmx2ps29s8gx7hz9mcq0sbrypsp-stdenv-linux"),("strictDeps",""),("system","i686-linux"),("version","1.8.3")])
```

It does indeed indicate that it's meant for an i686 system, which mine is not.
