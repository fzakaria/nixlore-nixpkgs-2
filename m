From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: init at 2023-03-10
Date: Thu, 18 May 2023 14:23:41 +0000
Message-ID: <229504.rc1197893716@nixpkgs.nixlore.dev>
In-Reply-To: <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
References: <229504@nixpkgs.nixlore.dev> <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229504#discussion_r1197893716
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dra-cla/default.nix b/pkgs/applications/video/dra-cla/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/CoolnsX/dra-cla";
> +    description = "A cli tool to browse and play korean drama, chinese drama";
> +    license = licenses.gpl3Plus;

Please correct me if I'm wrong, but I couldn't find anything suggesting the `plus` part

```suggestion
    license = licenses.gpl3Only;
```
