From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the correct way to disable directory indexing declaratively, using the nixos options in services.wordpress or services.httpd?
Date: Sun, 19 Dec 2021 03:28:42 +0000
Message-ID: <151159.c997323177@nixpkgs.nixlore.dev>
In-Reply-To: <151159@nixpkgs.nixlore.dev>
References: <151159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151159#issuecomment-997323177
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse ,

Thanks!
I tried out the configuration you mentioned and no `directory indexing is not disabled` error is being thrown anymore, which is great.
But, that also caused another error to be thrown:

`Fatal error: Uncaught Error: array_diff(): Argument #1 ($array) must be of type array, bool given
in /nix/store/7rip1dbvilj25rf4j9hn3az9q6mscfj3-wordpress-example.com-5.8.2/share/wordpress/wp-content/themes/nebula-9.6.15.894/libs/Admin/Dashboard.php on line 197, Call stack:
    array_diff()
    wp-content/themes/nebula-9.6.15.894/libs/Admin/Dashboard.php:197
    Nebula::dashboard_nebula_ataglance()
    wp-admin/includes/template.php:1395
    do_meta_boxes()
    wp-admin/includes/dashboard.php:265
    wp_dashboard()
    wp-admin/index.php:181`

I'm not sure if this error has to do with the configuration to disable directory indexing, or if it's an issue with the Nebula theme itself? Anyways, at least some good progress has been made with this issue.

Thanks again for the help!
