From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Tue, 20 Jun 2023 10:01:30 +0000
Message-ID: <237972.rc1235036768@nixpkgs.nixlore.dev>
In-Reply-To: <237972.rc1232371460@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.rc1232371460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1235036768
X-GitHub-Login: emilylange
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

Whoops, sorry. Totally missed the comment where you already mentioned that^^

Since you asked:
You could base this PR on top of https://github.com/NixOS/nixpkgs/pull/237651/commits/189e0ded75b46a9ab4bed91cb213744eae92e6ad from the other PR.

But it shouldn't matter all that much. The easiest would be to just wait for the other PR to get merged first :)
