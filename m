From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Sat, 17 Jun 2023 16:43:55 +0000
Message-ID: <237972.rc1233092812@nixpkgs.nixlore.dev>
In-Reply-To: <237972.rc1232371460@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.rc1232371460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1233092812
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/windows10-icons/default.nix b/pkgs/data/icons/windows10-icons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Windows 10 icon theme";
> +    homepage = "http://b00merang.weebly.com/windows-10.html";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ mib ];

My first PR #237651  - where I do add myself to the maintainers list - is going through the review process right now. Is it best to wait till it gets merged and FF this branch or should I add it to this PR too? (my concern is mainly merge conflicts, but if it's no problemo then I'll just copy the commit :))
