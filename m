From: "nbke" <nbke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Fri, 30 Oct 2020 17:00:27 +0000
Message-ID: <102100.c719674412@nixpkgs.nixlore.dev>
In-Reply-To: <102100@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100#issuecomment-719674412
X-GitHub-Login: nbke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test results on Linux
<pre>
sys.platform: linux
sys.version: 3.8.6 (default, Sep 23 2020, 13:54:27)
[GCC 9.3.0]
qt bindings: PyQt5 5.15.1 Qt 5.15.0
pyqtgraph: 0.11.0; None
config:
{'antialias': False,
 'background': 'k',
 'crashWarning': False,
 'editorCommand': None,
 'enableExperimental': False,
 'exitCleanup': True,
 'foreground': 'd',
 'imageAxisOrder': 'col-major',
 'leftButtonPan': True,
 'useOpenGL': False,
 'useWeave': False,
 'weaveDebug': False}
============================= test session starts ==============================
platform linux -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1 -- /nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3.8
cachedir: .pytest_cache
rootdir: /build/source, inifile: pytest.ini
collecting ... QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/build/runtime-nixbld'
collected 137 items / 7 deselected / 130 selected

examples/test_examples.py::testExamples[ Arrow.py - PyQt5 ] Arrow PASSED
examples/test_examples.py::testExamples[ PlotAutoRange.py - PyQt5 ] Auto-range PASSED
examples/test_examples.py::testExamples[ BarGraphItem.py - PyQt5 ] Bar Graph PASSED
examples/test_examples.py::testExamples[ Plotting.py - PyQt5 ] Basic Plotting PASSED
examples/test_examples.py::testExamples[ beeswarm.py - PyQt5 ] Beeswarm plot PASSED
examples/test_examples.py::testExamples[ ColorButton.py - PyQt5 ] ColorButton PASSED
examples/test_examples.py::testExamples[ CLIexample.py - PyQt5 ] Command-line usage PASSED
examples/test_examples.py::testExamples[ ConsoleWidget.py - PyQt5 0] Console PASSED
examples/test_examples.py::testExamples[ ConsoleWidget.py - PyQt5 1] ConsoleWidget PASSED
examples/test_examples.py::testExamples[ crosshair.py - PyQt5 ] Crosshair / Mouse interaction PASSED
examples/test_examples.py::testExamples[ FlowchartCustomNode.py - PyQt5 ] Custom Flowchart Nodes PASSED
examples/test_examples.py::testExamples[ customGraphicsItem.py - PyQt5 ] Custom Graphics PASSED
examples/test_examples.py::testExamples[ DataSlicing.py - PyQt5 ] Data Slicing PASSED
examples/test_examples.py::testExamples[ DataTreeWidget.py - PyQt5 ] DataTreeWidget PASSED
examples/test_examples.py::testExamples[ dockarea.py - PyQt5 ] Dock widgets PASSED
examples/test_examples.py::testExamples[ ErrorBarItem.py - PyQt5 ] ErrorBarItem PASSED
examples/test_examples.py::testExamples[ FillBetweenItem.py - PyQt5 ] FillBetweenItem PASSED
examples/test_examples.py::testExamples[ Flowchart.py - PyQt5 ] Flowcharts PASSED
examples/test_examples.py::testExamples[ GradientWidget.py - PyQt5 ] GradientWidget PASSED
examples/test_examples.py::testExamples[ GraphItem.py - PyQt5 ] GraphItem PASSED
examples/test_examples.py::testExamples[ GraphicsLayout.py - PyQt5 ] GraphicsLayout PASSED
examples/test_examples.py::testExamples[ hdf5.py - PyQt5 ] SKIPPED
examples/test_examples.py::testExamples[ HistogramLUT.py - PyQt5 ] Histogram / lookup table PASSED
examples/test_examples.py::testExamples[ histogram.py - PyQt5 ] Histograms PASSED
examples/test_examples.py::testExamples[ GLImageItem.py - PyQt5 ] Image PASSED
examples/test_examples.py::testExamples[ imageAnalysis.py - PyQt5 ] Image Analysis PASSED
examples/test_examples.py::testExamples[ Draw.py - PyQt5 ] ImageItem - draw PASSED
examples/test_examples.py::testExamples[ ImageItem.py - PyQt5 ] ImageItem - video PASSED
examples/test_examples.py::testExamples[ ImageView.py - PyQt5 ] ImageView PASSED
examples/test_examples.py::testExamples[ isocurve.py - PyQt5 ] IsocurveItem PASSED
examples/test_examples.py::testExamples[ GLIsosurface.py - PyQt5 ] Isosurface PASSED
examples/test_examples.py::testExamples[ JoystickButton.py - PyQt5 ] JoystickButton PASSED
examples/test_examples.py::testExamples[ fractal.py - PyQt5 ] Koch Fractal PASSED
examples/test_examples.py::testExamples[ CustomGraphItem.py - PyQt5 ] Labeled Graph PASSED
examples/test_examples.py::testExamples[ Legend.py - PyQt5 ] LegendItem PASSED
examples/test_examples.py::testExamples[ GLLinePlotItem.py - PyQt5 ] Line Plot PASSED
examples/test_examples.py::testExamples[ PlotSpeedTest.py - PyQt5 ] Line Plot update PASSED
examples/test_examples.py::testExamples[ linkedViews.py - PyQt5 ] Linked Views PASSED
examples/test_examples.py::testExamples[ GLMeshItem.py - PyQt5 ] Mesh PASSED
examples/test_examples.py::testExamples[ MultiPlotSpeedTest.py - PyQt5 ] Multiple plots PASSED
examples/test_examples.py::testExamples[ optics_demos.py - PyQt5 ] Optics PASSED
examples/test_examples.py::testExamples[ parametertree.py - PyQt5 ] ParameterTree PASSED
examples/test_examples.py::testExamples[ customPlot.py - PyQt5 ] Plot Customization PASSED
examples/test_examples.py::testExamples[ PlotWidget.py - PyQt5 ] PlotWidget PASSED
examples/test_examples.py::testExamples[ ROIExamples.py - PyQt5 ] Region-of-Interest PASSED
examples/test_examples.py::testExamples[ RemoteSpeedTest.py - PyQt5 ] SKIPPED
examples/test_examples.py::testExamples[ GLScatterPlotItem.py - PyQt5 ] Scatter Plot PASSED
examples/test_examples.py::testExamples[ ScatterPlot.py - PyQt5 ] Scatter Plot PASSED
examples/test_examples.py::testExamples[ ScatterPlotSpeedTest.py - PyQt5 ] Scatter Plot update PASSED
examples/test_examples.py::testExamples[ ScatterPlotWidget.py - PyQt5 ] ScatterPlotWidget PASSED
examples/test_examples.py::testExamples[ scrollingPlots.py - PyQt5 ] Scrolling plots PASSED
examples/test_examples.py::testExamples[ GLshaders.py - PyQt5 ] Shaders PASSED
examples/test_examples.py::testExamples[ relativity_demo.py - PyQt5 ] Special relativity PASSED
examples/test_examples.py::testExamples[ SpinBox.py - PyQt5 ] SpinBox PASSED
examples/test_examples.py::testExamples[ GLSurfacePlot.py - PyQt5 ] Surface Plot PASSED
examples/test_examples.py::testExamples[ Symbols.py - PyQt5 ] Symbols PASSED
examples/test_examples.py::testExamples[ TableWidget.py - PyQt5 ] TableWidget PASSED
examples/test_examples.py::testExamples[ text.py - PyQt5 ] Text Item PASSED
examples/test_examples.py::testExamples[ DateAxisItem.py - PyQt5 ] Timestamps on x axis PASSED
examples/test_examples.py::testExamples[ TreeWidget.py - PyQt5 ] TreeWidget PASSED
examples/test_examples.py::testExamples[ verlet_chain_demo.py - PyQt5 ] Verlet chain PASSED
examples/test_examples.py::testExamples[ VideoSpeedTest.py - PyQt5 ] Video speed test PASSED
examples/test_examples.py::testExamples[ ViewBoxFeatures.py - PyQt5 0] ViewBox PASSED
examples/test_examples.py::testExamples[ ViewBoxFeatures.py - PyQt5 1] ViewBox Features PASSED
examples/test_examples.py::testExamples[ GLVolumeItem.py - PyQt5 ] Volumetric PASSED
pyqtgraph/dockarea/tests/test_dock.py::test_dock PASSED
pyqtgraph/dockarea/tests/test_dock.py::test_closable_dock PASSED
pyqtgraph/dockarea/tests/test_dock.py::test_hide_title_dock PASSED
pyqtgraph/dockarea/tests/test_dockarea.py::test_dockarea === Main dock area ===
vertical
  horizontal
    dock ('dock 1', {})
    dock ('dock 2', {})
  tab
    dock ('dock 3', {})
    dock ('dock 4', {})
=== Main dock area ===
vertical
  horizontal
    dock ('dock 1', {})
    dock ('dock 2', {})
  tab
    dock ('dock 3', {})
    dock ('dock 4', {})
=== Main dock area ===
vertical
  horizontal
    dock ('dock 1', {})
    dock ('dock 2', {})
  tab
    dock ('dock 3', {})
    dock ('dock 4', {})
  dock ('dock 5', {})
=== Main dock area ===
horizontal
  horizontal
    dock ('dock2', {})
    vertical
      dock ('dock5', {})
      horizontal
        dock ('dock6', {})
        dock ('dock7', {})
  vertical
    dock ('dock8', {})
    dock ('dock4', {})
    dock ('dock1', {})
=== float 0 dock area ===
tab
  dock ('dock3', {})
PASSED
pyqtgraph/exporters/tests/test_csv.py::test_CSVExporter using /build/tmpq1xt21bl.csv as a temporary file
PASSED
pyqtgraph/exporters/tests/test_hdf5.py::test_HDF5Exporter[False] PASSED
pyqtgraph/exporters/tests/test_hdf5.py::test_HDF5Exporter[True] PASSED
pyqtgraph/exporters/tests/test_hdf5.py::test_HDF5Exporter_unequal_lengths PASSED
pyqtgraph/exporters/tests/test_image.py::test_ImageExporter_filename_dialog This plugin does not support propagateSizeHints()
PASSED
pyqtgraph/exporters/tests/test_svg.py::test_plotscene using /build/tmpm68vja22.svg as a temporary file
PASSED
pyqtgraph/exporters/tests/test_svg.py::test_simple using /build/tmpkpl4bz8p.svg as a temporary file
PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBox.py::test_ViewBox PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBox.py::test_ViewBox_setMenuEnabled PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBox.py::test_limits_and_resize SKIPPED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_normal PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_limit PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_range_limit PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_ratio PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_ratio2 PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_ratio_with_limits1 PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_ratio_with_limits2 PASSED
pyqtgraph/graphicsItems/ViewBox/tests/test_ViewBoxZoom.py::test_zoom_ratio_with_limits_out_of_range PASSED
pyqtgraph/graphicsItems/tests/test_AxisItem.py::test_AxisItem_stopAxisAtTick PASSED
pyqtgraph/graphicsItems/tests/test_AxisItem.py::test_AxisItem_viewUnlink PASSED
pyqtgraph/graphicsItems/tests/test_AxisItem.py::test_AxisItem_bottomRelink PASSED
pyqtgraph/graphicsItems/tests/test_AxisItem.py::test_AxisItem_leftRelink PASSED
pyqtgraph/graphicsItems/tests/test_ErrorBarItem.py::test_ErrorBarItem_defer_data PASSED
pyqtgraph/graphicsItems/tests/test_GraphicsItem.py::test_getViewWidget PASSED
pyqtgraph/graphicsItems/tests/test_GraphicsItem.py::test_getViewWidget_deleted PASSED
pyqtgraph/graphicsItems/tests/test_InfiniteLine.py::test_InfiniteLine PASSED
pyqtgraph/graphicsItems/tests/test_InfiniteLine.py::test_mouseInteraction PASSED
pyqtgraph/graphicsItems/tests/test_PlotDataItem.py::test_fft PASSED
pyqtgraph/graphicsItems/tests/test_PlotDataItem.py::test_setData PASSED
pyqtgraph/graphicsItems/tests/test_PlotDataItem.py::test_clear PASSED
pyqtgraph/graphicsItems/tests/test_PlotDataItem.py::test_clear_in_step_mode PASSED
pyqtgraph/graphicsItems/tests/test_PlotDataItem.py::test_clipping PASSED
pyqtgraph/graphicsItems/tests/test_ScatterPlotItem.py::test_scatterplotitem PASSED
pyqtgraph/graphicsItems/tests/test_ScatterPlotItem.py::test_init_spots PASSED
pyqtgraph/graphicsItems/tests/test_TextItem.py::test_TextItem_setAngle PASSED
pyqtgraph/imageview/tests/test_imageview.py::test_nan_image This plugin does not support propagateSizeHints()
PASSED
pyqtgraph/parametertree/tests/test_parametertypes.py::test_opts PASSED
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types PASSED
pyqtgraph/tests/test_configparser.py::test_longArrays PASSED
pyqtgraph/tests/test_configparser.py::test_multipleParameters PASSED
pyqtgraph/tests/test_exit_crash.py::test_exit_crash SKIPPED
pyqtgraph/tests/test_exit_crash.py::test_pg_exit QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/build/runtime-nixbld'
PASSED
pyqtgraph/tests/test_functions.py::testSolve3D PASSED
pyqtgraph/tests/test_functions.py::test_interpolateArray_order0 PASSED
pyqtgraph/tests/test_functions.py::test_interpolateArray_order1 PASSED
pyqtgraph/tests/test_functions.py::test_subArray PASSED
pyqtgraph/tests/test_functions.py::test_rescaleData PASSED
pyqtgraph/tests/test_functions.py::test_makeARGB PASSED
pyqtgraph/tests/test_functions.py::test_eq failed to evaluate equivalence for:
  a: <class 'pyqtgraph.tests.test_functions.test_eq.<locals>.NoEq'> <pyqtgraph.tests.test_functions.test_eq.<locals>.NoEq object at 0x7fffc5d1ca90>
  b: <class 'pyqtgraph.tests.test_functions.test_eq.<locals>.NoEq'> <pyqtgraph.tests.test_functions.test_eq.<locals>.NoEq object at 0x7fffc5d1ca30>
PASSED
pyqtgraph/tests/test_qt.py::test_isQObjectAlive PASSED
pyqtgraph/tests/test_qt.py::test_loadUiType PASSED
pyqtgraph/tests/test_ref_cycles.py::test_PlotWidget PASSED
pyqtgraph/tests/test_ref_cycles.py::test_ImageView PASSED
pyqtgraph/tests/test_ref_cycles.py::test_GraphicsWindow PASSED
pyqtgraph/tests/test_reload.py::test_reload
RELOAD FILE: /build/tmpn7ubq2dt/reload_test_mod.py
RELOAD MOD: /build/tmpn7ubq2dt/reload_test_mod.py
Reloading <module 'reload_test_mod' from '/build/tmpn7ubq2dt/reload_test_mod.py'>
  Updating class reload_test_mod.C (0xe51c60 -> 0x1c6ade0)
    Changed class for <reload_test_mod.C object at 0x7fffc5b660d0>
    Updating method fn
Reloading <module 'reload_test_mod' from '/build/tmpn7ubq2dt/reload_test_mod.py'>
  Updating class reload_test_mod.C (0x1c6ade0 -> 0x200a7b0)
    Changed class for <reload_test_mod.C object at 0x7fffc5b660d0>
    Updating method fn (and 1 previous versions)
    Updating method fn
PASSED
pyqtgraph/tests/test_srttransform3d.py::testMatrix PASSED
pyqtgraph/util/tests/test_lru_cache.py::testLRU PASSED
pyqtgraph/widgets/tests/test_combobox.py::test_combobox PASSED
pyqtgraph/widgets/tests/test_histogramlutwidget.py::testHistogramLUTWidget This plugin does not support propagateSizeHints()
PASSED
pyqtgraph/widgets/tests/test_spinbox.py::test_spinbox_formatting PASSED
pyqtgraph/widgets/tests/test_tablewidget.py::test_TableWidget PASSED

=============================== warnings summary ===============================
examples/syntax.py:124
  /build/source/examples/syntax.py:124: DeprecationWarning: invalid escape sequence \+
    '\+', '-', '\*', '/', '//', '\%', '\*\*',

examples/syntax.py:124
examples/syntax.py:124
  /build/source/examples/syntax.py:124: DeprecationWarning: invalid escape sequence \*
    '\+', '-', '\*', '/', '//', '\%', '\*\*',

examples/syntax.py:124
  /build/source/examples/syntax.py:124: DeprecationWarning: invalid escape sequence \%
    '\+', '-', '\*', '/', '//', '\%', '\*\*',

examples/syntax.py:126
  /build/source/examples/syntax.py:126: DeprecationWarning: invalid escape sequence \+
    '\+=', '-=', '\*=', '/=', '\%=',

examples/syntax.py:126
  /build/source/examples/syntax.py:126: DeprecationWarning: invalid escape sequence \*
    '\+=', '-=', '\*=', '/=', '\%=',

examples/syntax.py:126
  /build/source/examples/syntax.py:126: DeprecationWarning: invalid escape sequence \%
    '\+=', '-=', '\*=', '/=', '\%=',

examples/syntax.py:128
  /build/source/examples/syntax.py:128: DeprecationWarning: invalid escape sequence \^
    '\^', '\|', '\&', '\~', '>>', '<<',

examples/syntax.py:128
  /build/source/examples/syntax.py:128: DeprecationWarning: invalid escape sequence \|
    '\^', '\|', '\&', '\~', '>>', '<<',

examples/syntax.py:128
  /build/source/examples/syntax.py:128: DeprecationWarning: invalid escape sequence \&
    '\^', '\|', '\&', '\~', '>>', '<<',

examples/syntax.py:128
  /build/source/examples/syntax.py:128: DeprecationWarning: invalid escape sequence \~
    '\^', '\|', '\&', '\~', '>>', '<<',

examples/syntax.py:133
  /build/source/examples/syntax.py:133: DeprecationWarning: invalid escape sequence \{
    '\{', '\}', '\(', '\)', '\[', '\]',

examples/syntax.py:133
  /build/source/examples/syntax.py:133: DeprecationWarning: invalid escape sequence \}
    '\{', '\}', '\(', '\)', '\[', '\]',

examples/syntax.py:133
  /build/source/examples/syntax.py:133: DeprecationWarning: invalid escape sequence \(
    '\{', '\}', '\(', '\)', '\[', '\]',

examples/syntax.py:133
  /build/source/examples/syntax.py:133: DeprecationWarning: invalid escape sequence \)
    '\{', '\}', '\(', '\)', '\[', '\]',

examples/syntax.py:133
  /build/source/examples/syntax.py:133: DeprecationWarning: invalid escape sequence \[
    '\{', '\}', '\(', '\)', '\[', '\]',

examples/syntax.py:133
  /build/source/examples/syntax.py:133: DeprecationWarning: invalid escape sequence \]
    '\{', '\}', '\(', '\)', '\[', '\]',

pyqtgraph/graphicsItems/tests/test_InfiniteLine.py: 24 tests with warnings
  /build/source/pyqtgraph/widgets/GraphicsView.py:374: DeprecationWarning: an integer is required (got type float).  Implicit conversion to integers using __int__ is deprecated, and may be removed in a future version of Python.
    delta = Point(ev.pos() - QtCore.QPoint(*self.lastMousePos))

pyqtgraph/parametertree/tests/test_parametertypes.py: 12 tests with warnings
pyqtgraph/widgets/tests/test_spinbox.py: 24 tests with warnings
  /build/source/pyqtgraph/ThreadsafeTimer.py:26: DeprecationWarning: an integer is required (got type float).  Implicit conversion to integers using __int__ is deprecated, and may be removed in a future version of Python.
    self.timer.start(timeout)

pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
pyqtgraph/parametertree/tests/test_parametertypes.py::test_types
  /build/source/pyqtgraph/functions.py:376: DeprecationWarning: an integer is required (got type float).  Implicit conversion to integers using __int__ is deprecated, and may be removed in a future version of Python.
    c.setHsv(h, sat, v)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
===== 126 passed, 4 skipped, 7 deselected, 83 warnings in 88.01s (0:01:28) =====
</pre>

Which test is failing?
Can you enable verbose mode (-v) and disable capturing of the output (-s)?
```patch
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -39,7 +39,7 @@ in buildPythonPackage rec {
     export FONTCONFIG_FILE=${fontsConf}
 
     # disable 6 tests which try to clone https://github.com/pyqtgraph/test-data
-    ${python.interpreter} test.py --pyqt5 \
+    ${python.interpreter} test.py --pyqt5 -s -v \
       -k "not test_ImageItem and not test_ImageItem_axisorder \
       and not test_PlotCurveItem and not test_getArrayRegion \
       and not test_getArrayRegion_axisorder and not test_PolyLineROI"
```
