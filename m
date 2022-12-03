From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch-mailmover: init at 0.1.0
Date: Sat, 03 Dec 2022 15:01:28 +0000
Message-ID: <201203.rc1038788910@nixpkgs.nixlore.dev>
In-Reply-To: <201203.patch.6dd5d4a5d211@nixpkgs.nixlore.dev>
References: <201203@nixpkgs.nixlore.dev> <201203.patch.6dd5d4a5d211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201203#discussion_r1038788910
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cargoSha256 = "sha256-AW0mCdQN3WJhSErJ/MqnNIsRX+C6Pb/zHCQh7v/70MU=";
> +
> +  meta = with lib; {
> +    description = "Application to assign notmuch tagged mails to IMAP folders";
> +    homepage = "https://github.com/michaeladler/notmuch-mailmover/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [michaeladler archer-65];

`[ michaeladler archer-65 ]`
