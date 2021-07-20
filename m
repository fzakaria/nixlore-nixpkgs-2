From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnm: init at 1.26.0
Date: Tue, 20 Jul 2021 14:30:31 +0000
Message-ID: <130788.c883441329@nixpkgs.nixlore.dev>
In-Reply-To: <130788@nixpkgs.nixlore.dev>
References: <130788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130788#issuecomment-883441329
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failures due to suspicious `dns error` on Codespaces:

```
failures:
    archive::zip::tests::test_zip_extraction
    commands::install::tests::test_set_default_on_new_installation
    downloader::tests::test_installing_node_12
    downloader::tests::test_installing_npm
    remote_node_index::tests::test_list
    shell::infer::unix::tests::test_get_process_info
```

Wait for ofborg to see if there's something different

EDIT: OK, results are the same. Disabling these tests and try again
