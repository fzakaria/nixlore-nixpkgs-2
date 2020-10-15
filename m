From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 15 Oct 2020 11:37:02 +0000
Message-ID: <91121.rc505471385@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc505299488@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc505299488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505471385
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/snakeoil-certs.nix b/nixos/tests/common/acme/server/snakeoil-certs.nix
> @@ -1,172 +1,37 @@
> [...]
> -    qQqdgvxZ9MNwwMv9QVDZEnaaew3/oWOSmQGAai4hrc7gLMLJmIxzgfd5P6Dr06e4
> -    2zwsMuI8Qh/IDqu/CfmFYvaua0FEeyAtpoID9Y/KPM7fu9bJuxjZ6kqLVFkEi9nF
> -    /rCMchcSA8N2z/vLPabpNotO7OYH3VD7aQGTfCL82dMlp1vwZ39S3Z1TFLLh3MZ+
> -    BYcAv8kUvCV6kIdPAXvJRSQOJUlJRV7XiI2mwugdDzMx69wQ0Zc1e4WyGfiSiVYm
> -    ckSJ/EkxuwT/ZYLqCAKSFGMlFhad9g1Zyvd67XgfZq5p0pJTtGxtn5j8QHy6PM6m
> -    NbjvWnP8lDU8j2l3eSG58S14iGs=
> -    -----END CERTIFICATE-----
> -  '';

Ah hang on - cacerts has [preferLocalBuild set to true](https://github.com/NixOS/nixpkgs/commit/a915b33315946b9e7d164d57812ee16172ad65df#diff-a3aee8c63ea47cd6c5fa309cc35bf0a09d07d9c92bf62741d479c7ca30cfd60bR59), so surely setting preferLocalBuild for test certs too will ensure consistency?
