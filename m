From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Sun, 30 Jan 2022 20:20:21 +0000
Message-ID: <153388.c1025222649@nixpkgs.nixlore.dev>
In-Reply-To: <153388@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#issuecomment-1025222649
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, seafile test succeed on my side:

test output
```
(finished: waiting for file ‘/run/seafile/seafile.sock‘, in 1.06 seconds)
(finished: start seaf-server, in 8.23 seconds)
start seahub
server: waiting for unit seahub.service
server # [   15.641083] seahub-pre-start[940]: Warning: File comment has changed since version 6.3, while table `base_filecomment` is not migrated yet, please consider migrate it according to v6.3.0 release note, otherwise the file comment feature will not work correctly.
server # [   15.643070] seahub-pre-start[940]:
server # [   15.643572] seahub-pre-start[940]: Operations to perform:
server # [   15.645061] seahub-pre-start[940]:   Apply all migrations: abuse_reports, admin_log, api2, auth, avatar, base, captcha, contacts, contenttypes, database, drafts, file_participants, file_tags, group, institutions, invitations, notifications, ocm, options, profile, registration, related_files, repo_api_tokens, repo_auto_delete, repo_tags, revision_tag, role_permissions, sessions, share, tags, termsandconditions, trusted_ip, two_factor, wiki
server # [   15.652141] seahub-pre-start[940]: Running migrations:
server # [   15.652656] seahub-pre-start[940]:   Applying abuse_reports.0001_initial... OK
server # [   15.653382] seahub-pre-start[940]:   Applying admin_log.0001_initial... OK
server # [   15.655045] seahub-pre-start[940]:   Applying api2.0001_initial... OK
server # [   15.655650] seahub-pre-start[940]:   Applying contenttypes.0001_initial... OK
server # [   15.657032] seahub-pre-start[940]:   Applying contenttypes.0002_remove_content_type_name... OK
server # [   15.657800] seahub-pre-start[940]:   Applying auth.0001_initial... OK
server # [   15.663101] seahub-pre-start[940]:   Applying auth.0002_alter_permission_name_max_length... OK
server # [   15.663936] seahub-pre-start[940]:   Applying auth.0003_alter_user_email_max_length... OK
server # [   15.664651] seahub-pre-start[940]:   Applying auth.0004_alter_user_username_opts... OK
server # [   15.665422] seahub-pre-start[940]:   Applying auth.0005_alter_user_last_login_null... OK
server # [   15.666160] seahub-pre-start[940]:   Applying auth.0006_require_contenttypes_0002... OK
server # [   15.666864] seahub-pre-start[940]:   Applying auth.0007_alter_validators_add_error_messages... OK
server # [   15.672103] seahub-pre-start[940]:   Applying auth.0008_alter_user_username_max_length... OK
server # [   15.672944] seahub-pre-start[940]:   Applying auth.0009_alter_user_last_name_max_length... OK
server # [   15.673749] seahub-pre-start[940]:   Applying auth.0010_alter_group_name_max_length... OK
server # [   15.674533] seahub-pre-start[940]:   Applying auth.0011_update_proxy_permissions... OK
server # [   15.676044] seahub-pre-start[940]:   Applying avatar.0001_initial... OK
server # [   15.676665] seahub-pre-start[940]:   Applying tags.0001_initial... OK
server # [   15.678028] seahub-pre-start[940]:   Applying group.0001_initial... OK
server # [   15.678679] seahub-pre-start[940]:   Applying base.0001_initial... OK
server # [   15.684137] seahub-pre-start[940]:   Applying base.0002_reposecretkey... OK
server # [   15.684795] seahub-pre-start[940]:   Applying base.0003_auto_20181016_1242... OK
server # [   15.685501] seahub-pre-start[940]:   Applying captcha.0001_initial... OK
server # [   15.686145] seahub-pre-start[940]:   Applying contacts.0001_initial... OK
server # [   15.686788] seahub-pre-start[940]:   Applying database.0001_initial... OK
server # [   15.687438] seahub-pre-start[940]:   Applying database.0002_auto_20190129_2304... OK
server # [   15.689026] seahub-pre-start[940]:   Applying drafts.0001_initial... OK
server # [   15.689666] seahub-pre-start[940]:   Applying drafts.0002_draftreview_author... OK
server # [   15.695102] seahub-pre-start[940]:   Applying drafts.0003_auto_20190301_0648... OK
server # [   15.695841] seahub-pre-start[940]:   Applying drafts.0004_auto_20190610_0628... OK
server # [   15.696568] seahub-pre-start[940]:   Applying file_participants.0001_initial... OK
server # [   15.697283] seahub-pre-start[940]:   Applying repo_tags.0001_initial... OK
server # [   15.697938] seahub-pre-start[940]:   Applying file_tags.0001_initial... OK
server # [   15.698581] seahub-pre-start[940]:   Applying file_tags.0002_remove_filetags_parent_folder_uuid... OK
server # [   15.704124] seahub-pre-start[940]:   Applying institutions.0001_initial... OK
server # [   15.705700] seahub-pre-start[940]:   Applying institutions.0002_institutionquota... OK
server # [   15.706806] seahub-pre-start[940]:   Applying institutions.0003_auto_20180426_0710... OK
server # [   15.708021] seahub-pre-start[940]:   Applying invitations.0001_initial... OK
server # [   15.708683] seahub-pre-start[940]:   Applying invitations.0002_invitation_invite_type... OK
server # [   15.714087] seahub-pre-start[940]:   Applying invitations.0003_auto_20160510_1703... OK
server # [   15.714796] seahub-pre-start[940]:   Applying invitations.0004_auto_20160629_1610... OK
server # [   15.715519] seahub-pre-start[940]:   Applying invitations.0005_auto_20160629_1614... OK
server # [   15.716250] seahub-pre-start[940]:   Applying notifications.0001_initial... OK
server # [   15.716969] seahub-pre-start[940]:   Applying notifications.0002_auto_20180426_0710... OK
server # [   15.717685] seahub-pre-start[940]:   Applying notifications.0003_auto_20181115_0825... OK
server # [   15.723080] seahub-pre-start[940]:   Applying ocm.0001_initial... OK
server # [   15.723691] seahub-pre-start[940]:   Applying options.0001_initial... OK
server # [   15.724353] seahub-pre-start[940]:   Applying options.0002_auto_20181107_0811... OK
server # [   15.725071] seahub-pre-start[940]:   Applying profile.0001_initial... OK
server # [   15.725681] seahub-pre-start[940]:   Applying profile.0002_auto_20190122_0225... OK
server # [   15.726383] seahub-pre-start[940]:   Applying registration.0001_initial... OK
server # [   15.728032] seahub-pre-start[940]:   Applying related_files.0001_initial... OK
server # [   15.728684] seahub-pre-start[940]:   Applying repo_api_tokens.0001_initial... OK
server # [   15.734127] seahub-pre-start[940]:   Applying repo_auto_delete.0001_initial... OK
server # [   15.734809] seahub-pre-start[940]:   Applying revision_tag.0001_initial... OK
server # [   15.735476] seahub-pre-start[940]:   Applying role_permissions.0001_initial... OK
server # [   15.736182] seahub-pre-start[940]:   Applying sessions.0001_initial... OK
server # [   15.736802] seahub-pre-start[940]:   Applying share.0001_initial... OK
server # [   15.737421] seahub-pre-start[940]:   Applying termsandconditions.0001_initial... OK
server # [   15.739016] seahub-pre-start[940]:   Applying trusted_ip.0001_initial... OK
server # [   15.739647] seahub-pre-start[940]:   Applying two_factor.0001_initial... OK
server # [   15.745122] seahub-pre-start[940]:   Applying wiki.0001_initial... OK
server # [   15.745725] seahub-pre-start[940]:   Applying wiki.0002_auto_20180326_0548... OK
server # [   15.746412] seahub-pre-start[940]:   Applying wiki.0003_auto_20180428_0619... OK
server # [   15.985620] seahub-pre-start[991]: spawn /nix/store/a88ffxy8qzs39m6v8wnmy0p6fibkqsnq-seahub-8.0.8/manage.py createsuperuser --email=admin@example.com
server # [   20.262660] seahub-pre-start[991]: Password:
server # [   20.263536] seahub-pre-start[991]: Password (again):
server # [   20.276143] seahub-pre-start[991]: Superuser created successfully.
server # [   20.303489] systemd[1]: Started Seafile Server Web Frontend.
server # [   20.304178] systemd[1]: Reached target Seafile components.
server # [   20.304756] systemd[1]: Reached target Multi-User System.
server # [   20.305341] systemd[1]: Startup finished in 2.743s (kernel) + 17.558s (userspace) = 20.302s.
(finished: waiting for unit seahub.service, in 13.08 seconds)
server: waiting for unit nginx.service
(finished: waiting for unit nginx.service, in 0.13 seconds)
server: waiting for file ‘/run/seahub/gunicorn.sock‘
server # [   23.258770] gunicorn[1019]: [2022-01-30 20:09:07 +0000] [1019] [INFO] Starting gunicorn 20.1.0
server # [   23.261976] gunicorn[1019]: [2022-01-30 20:09:07 +0000] [1019] [INFO] Listening at: unix:/run/seahub/gunicorn.sock (1019)
server # [   23.264984] gunicorn[1019]: [2022-01-30 20:09:07 +0000] [1019] [INFO] Using worker: sync
server # [   23.269451] gunicorn[1046]: [2022-01-30 20:09:07 +0000] [1046] [INFO] Booting worker with pid: 1046
server # [   23.277311] gunicorn[1047]: [2022-01-30 20:09:07 +0000] [1047] [INFO] Booting worker with pid: 1047
server # [   23.303934] gunicorn[1048]: [2022-01-30 20:09:07 +0000] [1048] [INFO] Booting worker with pid: 1048
server # [   23.396394] gunicorn[1049]: [2022-01-30 20:09:07 +0000] [1049] [INFO] Booting worker with pid: 1049
(finished: waiting for file ‘/run/seahub/gunicorn.sock‘, in 3.20 seconds)
(finished: start seahub, in 16.41 seconds)
client1 fetch seahub page
client1: must succeed: curl -L http://server | grep 'Log In' >&2
client1: waiting for the VM to finish booting
client1: connected to guest root shell
client1: (connecting took 0.00 seconds)
(finished: waiting for the VM to finish booting, in 0.00 seconds)
client1 #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
client1 #                                  Dload  Upload   Total   Spent    Left  Speed
client1 #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
client1 #   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0<title>Log In - Private Seafile</title>
client1 #     <h1 class="login-panel-hd">Log In</h1>
client1 #         <button type="submit" class="submit btn btn-primary btn-block">Log In</button>
client1 # 100 12064  100 12064    0     0   3563      0  0:00:03  0:00:03 --:--:-- 13345100 12064  100 12064    0     0   3554      0  0:00:03  0:00:03 --:--:-- 13213
(finished: must succeed: curl -L http://server | grep 'Log In' >&2, in 3.49 seconds)
(finished: client1 fetch seahub page, in 3.49 seconds)
client1 connect
client1: waiting for unit default.target
(finished: waiting for unit default.target, in 0.10 seconds)
client1: must succeed: seaf-cli init -d . >&2
client1 # Writen seafile data directory /tmp/seafile-data to /root/.ccnet/seafile.ini
(finished: must succeed: seaf-cli init -d . >&2, in 0.53 seconds)
client1: must succeed: seaf-cli start >&2
client1 # New device id created
client1 # Starting seafile daemon ...
client1 # Started: seafile daemon ...
(finished: must succeed: seaf-cli start >&2, in 0.35 seconds)
client1: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2
client1 # Name  ID
(finished: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2, in 0.34 seconds)
client1: must succeed: seaf-cli create -s http://server -n test01 -u admin\@example.com -p seafile_password -t "first test library"
(finished: must succeed: seaf-cli create -s http://server -n test01 -u admin\@example.com -p seafile_password -t "first test library", in 0.34 seconds)
client1: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password |grep test01
(finished: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password |grep test01, in 0.32 seconds)
client1: must fail: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password |grep test02
(finished: must fail: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password |grep test02, in 0.32 seconds)
client1: must succeed: seaf-cli download -l 38a064b0-c7f6-4d39-bbfa-07f75ede49a7 -s http://server -u admin\@example.com -p seafile_password -d . >&2
client1 # Starting to download ...
client1 # Library 38a064b0-c7f6-4d39-bbfa-07f75ede49a7 will be downloaded to /tmp
(finished: must succeed: seaf-cli download -l 38a064b0-c7f6-4d39-bbfa-07f75ede49a7 -s http://server -u admin\@example.com -p seafile_password -d . >&2, in 0.33 seconds)
client1: must succeed: sleep 3
(finished: must succeed: sleep 3, in 3.03 seconds)
client1: must succeed: seaf-cli status |grep synchronized >&2
client1 # test01                                                synchronized
(finished: must succeed: seaf-cli status |grep synchronized >&2, in 0.28 seconds)
client1: must succeed: ls -la >&2
client1 # total 48
client1 # drwxrwxrwt 14 root root 4096 Jan 30 20:09 .
client1 # drwxr-xr-x 17 root root 4096 Jan 30 20:08 ..
client1 # drwxrwxrwt  2 root root 4096 Jan 30 20:08 .font-unix
client1 # drwxrwxrwt  2 root root 4096 Jan 30 20:08 .ICE-unix
client1 # drwxr-xr-x  2 root root 4096 Jan 30 20:09 seafile
client1 # drwxr-xr-x  8 root root 4096 Jan 30 20:09 seafile-data
client1 # drwx------  2 root root   40 Jan 30 20:08 shared
client1 # drwx------  3 root root 4096 Jan 30 20:08 systemd-private-f7b8b00c6dee4070b95c5884cf562f4d-nscd.service-nTjLbL
client1 # drwx------  3 root root 4096 Jan 30 20:08 systemd-private-f7b8b00c6dee4070b95c5884cf562f4d-systemd-logind.service-tUOleP
client1 # drwxr-xr-x  2 root root 4096 Jan 30 20:09 test01
client1 # drwxrwxrwt  2 root root 4096 Jan 30 20:08 .Test-unix
client1 # drwxrwxrwt  2 root root 4096 Jan 30 20:08 .X11-unix
client1 # drwxr-xr-x  2 root root   40 Jan 30 20:08 xchg
client1 # drwxrwxrwt  2 root root 4096 Jan 30 20:08 .XIM-unix
(finished: must succeed: ls -la >&2, in 0.04 seconds)
client1: must succeed: ls -la test01 >&2
client1 # total 8
client1 # drwxr-xr-x  2 root root 4096 Jan 30 20:09 .
client1 # drwxrwxrwt 14 root root 4096 Jan 30 20:09 ..
(finished: must succeed: ls -la test01 >&2, in 0.02 seconds)
client1: must succeed: sleep 2
(finished: must succeed: sleep 2, in 2.02 seconds)
client1: must succeed: seaf-cli status |grep synchronized >&2
client1 # test01                                                synchronized
(finished: must succeed: seaf-cli status |grep synchronized >&2, in 0.29 seconds)
(finished: client1 connect, in 8.32 seconds)
client2 sync
client2: waiting for unit default.target
client2: waiting for the VM to finish booting
client2: connected to guest root shell
client2: (connecting took 0.00 seconds)
(finished: waiting for the VM to finish booting, in 0.00 seconds)
(finished: waiting for unit default.target, in 0.10 seconds)
client2: must succeed: seaf-cli init -d . >&2
client2 # Writen seafile data directory /tmp/seafile-data to /root/.ccnet/seafile.ini
(finished: must succeed: seaf-cli init -d . >&2, in 0.54 seconds)
client2: must succeed: seaf-cli start >&2
client2 # New device id created
client2 # Starting seafile daemon ...
client2 # Started: seafile daemon ...
(finished: must succeed: seaf-cli start >&2, in 0.37 seconds)
client2: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2
client2 # Name  ID
client2 # test01 38a064b0-c7f6-4d39-bbfa-07f75ede49a7
(finished: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2, in 0.34 seconds)
client2: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password |grep test01 |cut -d' ' -f 2
(finished: must succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password |grep test01 |cut -d' ' -f 2, in 0.38 seconds)
client2: must succeed: seaf-cli download -l 38a064b0-c7f6-4d39-bbfa-07f75ede49a7 -s http://server -u admin\@example.com -p seafile_password -d . >&2
client2 # Starting to download ...
client2 # Library 38a064b0-c7f6-4d39-bbfa-07f75ede49a7 will be downloaded to /tmp
(finished: must succeed: seaf-cli download -l 38a064b0-c7f6-4d39-bbfa-07f75ede49a7 -s http://server -u admin\@example.com -p seafile_password -d . >&2, in 0.36 seconds)
client2: must succeed: sleep 3
(finished: must succeed: sleep 3, in 3.04 seconds)
client2: must succeed: seaf-cli status |grep synchronized >&2
client2 # test01                                                synchronized
(finished: must succeed: seaf-cli status |grep synchronized >&2, in 0.28 seconds)
client2: must succeed: ls -la test01 >&2
client2 # total 12
client2 # drwxr-xr-x  2 root root 4096 Jan 30 20:09 .
client2 # drwxrwxrwt 14 root root 4096 Jan 30 20:09 ..
client2 # -rw-r--r--  1 root root    4 Jan 30 20:09 first_file
(finished: must succeed: ls -la test01 >&2, in 0.03 seconds)
client2: must succeed: [ `cat test01/first_file` = "bla" ]
(finished: must succeed: [ `cat test01/first_file` = "bla" ], in 0.02 seconds)
(finished: client2 sync, in 5.45 seconds)
(finished: run the VM test script, in 42.02 seconds)
test script finished in 42.16s
cleanup
kill machine (pid 10)
client1 # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9)
kill machine (pid 23)
client2 # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9)
kill machine (pid 36)
server # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9)
(finished: cleanup, in 0.04 seconds)
kill vlan (pid 9)
kill vlan (pid 8)
kill vlan (pid 7)
/nix/store/sblf5kkmpw3d7sipnzb6vjmip28sxm0s-vm-test-run-seafile
```
ofborg test on aarch64 [just succeeded](https://logs.nix.ci/?key=nixos/nixpkgs.153388&attempt_id=5efcf6f4-dadf-4c37-b09c-fd679c039bb0) as well.
