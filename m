From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 23 Sep 2021 14:31:51 +0000
Message-ID: <102547.c925871892@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-925871892
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are the referrers for the `0.3.30` old pipewire service I have running:
```
/nix/store/7cz4k6ab3z87cgrvcjfw4193jbh6y1vz-pipewire-0.3.30
/nix/store/3accqb66id153gvkgr857j4xsfyvlgbw-home-manager-path
/nix/store/iqdil2mamd0ph8k3szl0isz4ywbxvc2j-hm_pipewirepipewire.conf
/nix/store/4k7pphs23sgb261znaiq8gfx8k8vkvrv-home-manager-files
/nix/store/7iiw4y4izhfa6282dy2ahm79lljcyzjv-user-units
/nix/store/8r6688mj4jayprfjm6ivzfmk994y7h9p-user-units
/nix/store/8s75i8w27arbv3l37nh0jxrarqyv89lj-system-path
/nix/store/9n0ndgcl4j46dqhn07bjpqk3mcw1jbwa-home-manager-path
/nix/store/a9q66cyg7xdlhf6d2m1nnwbmdhnibasn-home-manager-path
/nix/store/ab3aiwnmv2qjxnw962q0w0as2kpbqgjb-pipewire.service
/nix/store/cn5myh08j0qkrkbg5j7hzapmcwi500kd-home-manager-files
/nix/store/crsfdd5f0m2mg8cbzj6f6zydd09s09wy-system-path
/nix/store/g7hqxn6qdmwa1fmrqibz6bi5w0qlrvh0-home-manager-path
/nix/store/gngrr2zvdrkz9cz3mvcd5gwrv8afr8va-user-units
/nix/store/h8z2vb2j3djs7n87qbjwxg86869rzwnq-home-manager-path
/nix/store/hg7gqdkay10k8cy7f3xvy1p25890bac0-home-manager-path
/nix/store/i7p1vil3h6yril2804awi17mnq85cvvf-system-path
/nix/store/l4bpsyqkmpiyqcwf20pwmk87g0vkk2rv-home-manager-path
/nix/store/mk9gi7vz9la5f5pgfhrcg2wnpwxah4zv-user-units
/nix/store/mn2nqriq8gi4da5srxh41bk44qpv5yhd-user-units
/nix/store/nhqfbagxbawc2zcjy9s2m02qjbjwnxrv-home-manager-path
/nix/store/p2dj5mmvk67hnfydca1v5yni7ay2d8cq-home-manager-path
/nix/store/phfzii9ribx35lzl7ychln6hb9whl1sw-home-manager-path
/nix/store/rzwrf049vvdfdlmc8w4j9y1jx1rr540f-home-manager-path
/nix/store/xffyshhc3kq6skpd509c5f1jw2xbhvcc-system-path
/nix/store/xfh9ffjgzpynm79bim4n92pc1sjqcap9-home-manager-files
/nix/store/yysj4qd8qxzrq4jfyqx1scarlqhq93vd-unit-systemd-udevd.service
/nix/store/zd14k1i4rmkb9gk0qq9whbcqadp8hrid-user-units
```

I thought home-manager is not supposed to start a pipewire service at all.
