From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-platform: update 5.3.0 -> 5.5.0
Date: Mon, 18 Jan 2021 18:48:55 +0000
Message-ID: <91231.rc559747572@nixpkgs.nixlore.dev>
In-Reply-To: <91231.patch.bbef2162ec41@nixpkgs.nixlore.dev>
References: <91231@nixpkgs.nixlore.dev> <91231.patch.bbef2162ec41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91231#discussion_r559747572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/confluent-platform/default.nix b/pkgs/servers/confluent-platform/default.nix
> @@ -47,15 +47,16 @@ stdenv.mkDerivation rec {
> [...]
>          --set JAVA_HOME "${jre}" \
>          --set KAFKA_LOG_DIR "/tmp/apache-kafka-logs" \
> +        --set CONFLUENT_HOME "$out" \
>          --prefix PATH : "${jre}/bin:${bash}/bin:${gnused}/bin"
>      done
>    '';
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
