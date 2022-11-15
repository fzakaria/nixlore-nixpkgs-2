From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82: init at 8.2.0rc6
Date: Tue, 15 Nov 2022 21:25:12 +0000
Message-ID: <201000.c1315882454@nixpkgs.nixlore.dev>
In-Reply-To: <201000@nixpkgs.nixlore.dev>
References: <201000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201000#issuecomment-1315882454
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just built all the things from this PR:
```
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

4 packages failed to build:
php82Extensions.datadog_trace php82Extensions.gnupg php82Extensions.pdo_oci php82Extensions.xdebug

99 packages built:
php82 php82Extensions.amqp php82Extensions.apcu php82Extensions.ast php82Extensions.bcmath php82Extensions.bz2 php82Extensions.calendar php82Extensions.couchbase php82Extensions.ctype php82Extensions.curl php82Extensions.dba php82Extensions.dom php82Extensions.ds php82Extensions.enchant php82Extensions.event php82Extensions.exif php82Extensions.ffi php82Extensions.fileinfo php82Extensions.filter php82Extensions.ftp php82Extensions.gd php82Extensions.gettext php82Extensions.gmp php82Extensions.grpc php82Extensions.iconv php82Extensions.igbinary php82Extensions.imagick php82Extensions.imap php82Extensions.inotify php82Extensions.intl php82Extensions.ldap php82Extensions.mailparse php82Extensions.maxminddb php82Extensions.mbstring php82Extensions.memcached php82Extensions.mongodb php82Extensions.mysqli php82Extensions.mysqlnd php82Extensions.oci8 php82Extensions.opcache php82Extensions.openssl php82Extensions.openswoole php82Extensions.pcntl php82Extensions.pcov php82Extensions.pdlib php82Extensions.pdo php82Extensions.pdo_dblib php82Extensions.pdo_mysql php82Extensions.pdo_odbc php82Extensions.pdo_pgsql php82Extensions.pdo_sqlite php82Extensions.pdo_sqlsrv php82Extensions.pgsql php82Extensions.pinba php82Extensions.posix php82Extensions.protobuf php82Extensions.pspell php82Extensions.rdkafka php82Extensions.readline php82Extensions.redis php82Extensions.session php82Extensions.shmop php82Extensions.simplexml php82Extensions.smbclient php82Extensions.snmp php82Extensions.snuffleupagus php82Extensions.soap php82Extensions.sockets php82Extensions.sodium php82Extensions.sqlite3 php82Extensions.sqlsrv php82Extensions.swoole php82Extensions.sysvmsg php82Extensions.sysvsem php82Extensions.sysvshm php82Extensions.tidy php82Extensions.tokenizer php82Extensions.xml php82Extensions.xmlreader php82Extensions.xmlwriter php82Extensions.xsl php82Extensions.yaml php82Extensions.zend_test php82Extensions.zip php82Extensions.zlib php82Packages.box php82Packages.composer php82Packages.deployer php82Packages.grumphp php82Packages.phing php82Packages.phive php82Packages.php-cs-fixer php82Packages.php-parallel-lint php82Packages.phpcbf php82Packages.phpcs php82Packages.phpmd php82Packages.phpstan php82Packages.psalm php82Packages.psysh
```

I'd say that the 4 failed packages would either have to be updated or marked as broken :slightly_smiling_face:
