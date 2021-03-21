From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: init at 2.5.0
Date: Sun, 21 Mar 2021 03:55:38 +0000
Message-ID: <96001.rc598216344@nixpkgs.nixlore.dev>
In-Reply-To: <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
References: <96001@nixpkgs.nixlore.dev> <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96001#discussion_r598216344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +    )
> +    (
> +      fetchpatch {
> +        url = "https://github.com/tensorflow/tensorflow/commit/20a904017c374fe58d67028453648e96cc7afb93.patch";
> +        sha256 = "1dk6kxwv25yq6kp9rr59wc7lnf6pq7a6ssqc15b5nvclxx3h701g";
> +      }
> +    )
> +  ];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://github.com/tensorflow/tensorflow/commit/72cd947f231950d7ecd1406b5a67388fef7133ea.patch";
      sha256 = "0hlz64nap6rbb0p06paxlb6dy702r5qhwghlzvwla3qm5w88rmw6";
    })
    (fetchpatch {
      url = "https://github.com/tensorflow/tensorflow/commit/b66f1593e8c4331890dff94ada5e13fbb2ac893b.patch";
      sha256 = "04fbncpwajjlqhrhzqi0xxmvf9pg2flgyzsjlk6jhnrhkdgm5gmw";
    })
    (fetchpatch {
      url = "https://github.com/tensorflow/tensorflow/commit/ccbbc5846c8fadd8dfda27d1b4b47eeb496b0a78.patch";
      sha256 = "05saq40qjws0lkl1zf9vn4v0yq929a8cf5wvvggjq34699fhjxbj";
    })
    (fetchpatch {
      url = "https://github.com/tensorflow/tensorflow/commit/20a904017c374fe58d67028453648e96cc7afb93.patch";
      sha256 = "1dk6kxwv25yq6kp9rr59wc7lnf6pq7a6ssqc15b5nvclxx3h701g";
    })
  ];
```
