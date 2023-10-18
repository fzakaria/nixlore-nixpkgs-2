From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: init at 0.6.0
Date: Wed, 18 Oct 2023 10:48:39 +0000
Message-ID: <232891.c1768186701@nixpkgs.nixlore.dev>
In-Reply-To: <232891@nixpkgs.nixlore.dev>
References: <232891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232891#issuecomment-1768186701
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dit7ya looking at ofborg it looks like we have some test failures though
```
service::db::compact::file_list::tests::test_file_list_offset
       >     service::db::compact::file_list::tests::test_file_list_process_offset
       >     service::db::compact::files::tests::test_files
       >     service::db::user::tests::test_user
       >     service::triggers::tests::test_triggers
```
