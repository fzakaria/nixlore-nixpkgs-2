From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Sun, 22 Oct 2023 03:41:44 +0000
Message-ID: <209545.c1773984491@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-1773984491
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we get past the license issue, we still have a number of libraries that Crossover reports as missing in `Help`->`System Information` that may break certain things:

1. Missing 32-bit libcapi20.so.3 library
2. Missing 32-bit libgssapi_krb5.so.2 library
3. Missing 32-bit libkrb5.so.3 library
4. Missing 32-bit libodbc.so.2 library
5. Missing 32-bit libOSMesa.so.8 library
6. Missing 32-bit libpcap.so.0.8 library
7. Missing 32-bit libv4l2.so.0 library
8. Missing 64-bit libcapi20.so.3 library
9. Missing 64-bit libgssapi_krb5.so.2 library
10. Missing 64-bit libkrb5.so.3 library
11. Missing 64-bit libodbc.so.2 library
12. Missing 64-bit libOSMesa.so.8 library
13. Missing 64-bit libpcap.so.0.8 library
14. Missing 64-bit libv4l2.so.0 library
15. The gst-libav 32-bit GStreamer plugins appear to be missing avdec_eac3
16. The gst-libav 64-bit GStreamer plugins appear to be missing avdec_eac3
17. The gst-plugins-bad 32-bit GStreamer plugins appear to be missing h264parse
18. The gst-plugins-bad 64-bit GStreamer plugins appear to be missing h264parse
