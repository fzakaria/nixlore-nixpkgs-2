From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.48.0 -> 0.49.0
Date: Sat, 30 Jan 2021 05:12:48 +0000
Message-ID: <111243.c770159381@nixpkgs.nixlore.dev>
In-Reply-To: <111243@nixpkgs.nixlore.dev>
References: <111243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111243#issuecomment-770159381
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some test failing:

```
builder for '/nix/store/dpfs8k01sawic90bnx0p3xi9h0ph9cmz-starship-0.49.0.drv' failed with exit code 101; last 10 log lines:
      modules::username::tests::ssh_connection
      modules::username::tests::ssh_connection_client
      modules::username::tests::ssh_connection_tty
      modules::username::tests::ssh_wo_username
      modules::zig::tests::folder_with_zig_file
      modules::zig::tests::folder_without_zig
```
