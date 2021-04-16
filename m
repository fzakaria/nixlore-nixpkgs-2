From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 18:51:57 +0000
Message-ID: <119628.rc615059394@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.bb6e3478633c@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.bb6e3478633c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615059394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homeconnect/default.nix b/pkgs/development/python-modules/homeconnect/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pythonImportsCheck = [ "homeconnect" ];
> +
> +  meta = with lib; {
> +    description = "Simple Python client for the BSH Home Connect REST API implementing OAuth 2 authentication, REST calls, and SSE event stream parsing";
> +    homepage = "https://github.com/DavidMStraub/homeconnect";
> +    changelog = "https://github.com/DavidMStraub/homeconnect/releases/tag/v${version}";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ maintainers.ulrikstrid ];

```suggestion
    maintainers = with maintainers; [ ulrikstrid ];
```
