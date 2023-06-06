From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Tue, 06 Jun 2023 18:13:33 +0000
Message-ID: <235951.rc1220100290@nixpkgs.nixlore.dev>
In-Reply-To: <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev> <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#discussion_r1220100290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  # ERROR tests/client/test_api.py
> +  # ERROR tests/client/test_dataset.py
> +  # ERROR tests/client/test_feedback.py
> +  # ERROR tests/functional_tests/test_log_for_token_classification.py
> +  # ERROR tests/labeling/text_classification/test_label_errors.py
> +  # ERROR tests/listeners/test_listener.py - RuntimeError: Failed to import argilla.listeners.listener becaus>
> +  # ERROR tests/server/datasets/test_dao.py - argilla.server.daos.backend.base.GenericSearchError: Connection>
> +  # ERROR tests/server/info/test_api.py

Those lines are not really helpful. Either you post the complete test errors or not.
