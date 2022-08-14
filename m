From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 14 Aug 2022 12:36:23 +0000
Message-ID: <161805.c1214363761@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214363761
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it did apply migrations from the looks of it~
![image](https://user-images.githubusercontent.com/6453661/184537039-f0db77a6-da64-4ac2-993f-15f52b532b19.png)


but it still tried to go for the second time: 
```
Aug 14 16:34:28 yuna outline-pre-start[1011706]: Sequelize CLI [Node: 16.16.0, CLI: 6.4.1, ORM: 6.20.1]
Aug 14 16:34:28 yuna outline-pre-start[1011706]: Loaded configuration file "database.json".
Aug 14 16:34:28 yuna outline-pre-start[1011706]: Using environment "production".
Aug 14 16:34:28 yuna outline-pre-start[1011706]: No migrations were executed, database schema was already up to date.
Aug 14 16:34:28 yuna systemd[1]: Started Outline wiki and knowledge base.
░░ Subject: Unit outline.service has finished start-up
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Unit outline.service has finished starting up.
░░
░░ The start-up result is RESULT.
Aug 14 16:34:30 yuna outline-start[1011723]: {"label":"lifecycle","level":"info","message":"Note: Restricting process count to 1 due to use of collaborative service"}
Aug 14 16:34:30 yuna outline-start[1011723]: {"label":"lifecycle","level":"info","message":"\nIs your team enjoying Outline? Consider supporting future development by sponsoring the project:\n\nhttps://github.com/sponsors/outline\n"}
Aug 14 16:34:30 yuna outline-start[1011723]: warning Skipping preferred cache folder "/var/empty/.cache/yarn" because it is not writable.
Aug 14 16:34:30 yuna outline-start[1011723]: warning Selected the next writable cache folder in the list, will be "/tmp/.yarn-cache-995".
Aug 14 16:34:30 yuna outline-start[1011723]: error Command "sequelize" not found.
Aug 14 16:34:30 yuna outline-start[1011723]: {"level":"warn","message":"Command failed: yarn sequelize db:migrate:status --env=production-ssl-disabled\nwarning Skipping preferred cache folder \"/var/empty/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \"/tmp/.yarn-cache-995\".\nerror Command \"sequelize\" not found.\n"}
Aug 14 16:34:30 yuna systemd[1]: outline.service: Main process exited, code=exited, status=1/FAILURE
Aug 14 16:34:30 yuna systemd[1]: outline.service: Failed with result 'exit-code'.
Aug 14 16:34:30 yuna systemd[1]: outline.service: Consumed 2.709s CPU time, no IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit outline.service completed and consumed the indicated resources.
Aug 14 16:34:30 yuna systemd[1]: outline.service: Scheduled restart job, restart counter is at 109.
░░ Subject: Automatic restarting of a unit has been scheduled
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Automatic restarting of the unit outline.service has been scheduled, as the result for
░░ the configured Restart= setting for the unit.
Aug 14 16:34:30 yuna systemd[1]: Stopped Outline wiki and knowledge base.
░░ Subject: Unit outline.service has finished shutting down
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Unit outline.service has finished shutting down.
Aug 14 16:34:30 yuna systemd[1]: outline.service: Consumed 2.709s CPU time, no IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit outline.service completed and consumed the indicated resources.
Aug 14 16:34:30 yuna systemd[1]: Starting Outline wiki and knowledge base...
░░ Subject: Unit outline.service has begun start-up
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Unit outline.service has begun starting up.
Aug 14 16:34:31 yuna outline-pre-start[1011796]: Sequelize CLI [Node: 16.16.0, CLI: 6.4.1, ORM: 6.20.1]
Aug 14 16:34:31 yuna outline-pre-start[1011796]: Loaded configuration file "database.json".
Aug 14 16:34:31 yuna outline-pre-start[1011796]: Using environment "production".
Aug 14 16:34:31 yuna outline-pre-start[1011796]: No migrations were executed, database schema was already up to date.
Aug 14 16:34:31 yuna systemd[1]: Started Outline wiki and knowledge base.
░░ Subject: Unit outline.service has finished start-up
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Unit outline.service has finished starting up.
░░
░░ The start-up result is RESULT.
```
