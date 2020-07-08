From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 21:23:58 +0000
Message-ID: <92468.rc451833481@nixpkgs.nixlore.dev>
In-Reply-To: <92468.rc451791823@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.rc451791823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451833481
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      Unlike the expensive dedicated hardware videobridges, Jitsi Videobridge does not mix the video
> +      channels into a composite video stream, but only relays the received video channels to all call
> +      participants. Therefore, while it does need to run on a server with good network bandwidth,
> +      CPU horsepower is not that critical for performance.
> +    '';
> +    homepage = "https://github.com/jitsi/jitsi-videobridge";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Thanks for the clarification. I guess I missed that originally, sorry!
