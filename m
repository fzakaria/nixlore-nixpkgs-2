From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Thu, 17 Sep 2020 20:42:33 +0000
Message-ID: <96895.c694489256@nixpkgs.nixlore.dev>
In-Reply-To: <96895@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#issuecomment-694489256
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting these errors when trying to use it: 
```
sox FAIL formats: can't open output file `Lyrebird-Output': can not open audio device: No such entity
No PulseAudio daemon running, or not running as session daemon.
Traceback (most recent call last):
  File "/nix/store/j475am9xsjzyvxjdgab6xmljj1l1dk2b-lyrebird-1.1.0/share/lyrebird/app/mainwindow.py", line 162, in toggle_activated
    null_sink = subprocess.check_call(
  File "/nix/store/bs03sg8b0gq2zr4v252hh9psp780qj5q-python3-3.8.5/lib/python3.8/subprocess.py", line 364, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['pacmd', 'load-module', 'module-null-sink', 'sink_name=Lyrebird-Output']' returned non-zero exit status 1.
```
wat do I need to do? otherwise looks good
